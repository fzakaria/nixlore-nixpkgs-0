From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: allow `systemd reload`ing the service
Date: Fri, 21 Aug 2026 15:34:15 +0000
Message-ID: <541058.rc3831548940@nixpkgs.nixlore.dev>
In-Reply-To: <541058.patch.493fe388bd9d@nixpkgs.nixlore.dev>
References: <541058@nixpkgs.nixlore.dev> <541058.patch.493fe388bd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541058#discussion_r3831548940
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -825,6 +825,7 @@ in
>              RestrictSUIDSGID = true;
>              ExecReload = [
>                " " # This is needed to clear the ExecReload definitions from upstream

I inspected the output of the crowdsec package as a smoketest, but it doesn't seem to output the upstream systemd units. It doesn't really affect this change though.
