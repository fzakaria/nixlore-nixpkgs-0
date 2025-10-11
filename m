From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Sat, 11 Oct 2025 05:58:10 +0000
Message-ID: <450370.c3392957345@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3392957345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I add `systemd.services.xen-guest-agent.wantedBy = [ "multi-user.target" ];` under the systemd package command, it does work

That's not what you said initially. You claimed that a bad unit file is generated,
