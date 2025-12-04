From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: change actionmailer arguments to fix sendmail
Date: Thu, 04 Dec 2025 09:30:13 +0000
Message-ID: <465655.rc2588237661@nixpkgs.nixlore.dev>
In-Reply-To: <465655.rc2588169691@nixpkgs.nixlore.dev>
References: <465655@nixpkgs.nixlore.dev> <465655.rc2588169691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465655#discussion_r2588237661
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch b/pkgs/by-name/gi/gitlab/remove-hardcoded-locations.patch
> @@ -12,7 +12,7 @@ index e1a7db8d860..5823f170410 100644
>  -  # # }
>  +  config.action_mailer.sendmail_settings = {
>  +    location: '/run/wrappers/bin/sendmail',

I searched through nixpkgs and this seems to be way its done everywhere if one just wants to use systems sendmail.

On my browsing I spotted this is also needed to be updated in the nix-options example.
