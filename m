From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Sun, 21 Jun 2026 03:21:13 +0000
Message-ID: <533428.c4760773683@nixpkgs.nixlore.dev>
In-Reply-To: <533428@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#issuecomment-4760773683
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @uninsane I believe I have fixed the issue, it's a bit of a weird one. You can see massive comment in this last commit dde7915 to see how weird of an issue it was. I really appreciate your time for testing it out.

> Possibly relevant?
> https://github.com/NixOS/nixpkgs/issues/494310

@cynicsketch 

I don't necessarily think that is the case. The description is a bit strange but I believe they were unable to run gzip within an incus container. I honestly do not know if my change would affect that... given that the solution is so gross and convoluted.
