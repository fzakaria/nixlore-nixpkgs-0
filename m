From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mailman: unpin Django
Date: Fri, 27 Feb 2026 11:11:09 +0000
Message-ID: <492807.rc2863806903@nixpkgs.nixlore.dev>
In-Reply-To: <492807.patch.1c4fb7aa84e5@nixpkgs.nixlore.dev>
References: <492807@nixpkgs.nixlore.dev> <492807.patch.1c4fb7aa84e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492807#discussion_r2863806903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
> @@ -26,9 +26,6 @@ lib.fix (
>              [1] 72a14ea563a3f5bf85db659349a533fe75a8b0ce
>              [2] f931bc81d63f5cfda55ac73d754c87b3fd63b291
>            */
> -          # https://gitlab.com/mailman/hyperkitty/-/merge_requests/681
> -          django = super.django_4;

Preference to keep the pin and move it to `django_5`. Makes it easier to move the default django around without breaking apps.
