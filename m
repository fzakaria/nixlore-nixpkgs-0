From: "declarative-dale" <declarative-dale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Sat, 11 Oct 2025 00:32:34 +0000
Message-ID: <450370.c3392667184@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3392667184
X-GitHub-Login: declarative-dale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron Yes, it is broken. The exact reason I gave for why it's broken may have been wrong but if you install it as a system package and then cat the service file, it is clearly malformed and won't start.
