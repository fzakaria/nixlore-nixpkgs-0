From: "declarative-dale" <declarative-dale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Sat, 11 Oct 2025 06:13:11 +0000
Message-ID: <450370.c3392966349@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3392966349
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda if I cat the unit file as shown in the Log section when I install it as a systemd package, it is malformed but adding 'systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];' fixes it. I did not realize that this is a "quirk" of how NixOS handles systemd services for packages and is not an issue specific to this package
