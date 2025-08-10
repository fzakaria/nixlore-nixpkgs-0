From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: move some things from the nixpkgs changelog to here
Date: Sun, 10 Aug 2025 11:54:03 +0000
Message-ID: <432348.rc2265248978@nixpkgs.nixlore.dev>
In-Reply-To: <432348.patch.8c1d1b0249b8@nixpkgs.nixlore.dev>
References: <432348@nixpkgs.nixlore.dev> <432348.patch.8c1d1b0249b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432348#discussion_r2265248978
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -34,8 +34,6 @@
>  
>  - `conftest` since `0.60.0` has moved to use rego `v1` as default. To continue using `v0` use `--rego-version v0`. For more information about upgrading to Rego v1 syntax, see the [upstream docs](https://www.openpolicyagent.org/docs/latest/v0-upgrade/).
>  
> -- `stalwart-mail` since `0.13.0` "introduces a significant redesign of the MTA’s delivery and queueing subsystem". See [the upgrading announcement for the `0.13.0` release](https://github.com/stalwartlabs/stalwart/blob/89b561b5ca1c5a11f2a768b4a2cfef0f473b7a01/UPGRADING.md#upgrading-from-v012x-and-v011x-to-v013x).
> -

This seems like an entry about a *package*, not a NixOS module, so the nixpkgs release note seem to be the right place here?
