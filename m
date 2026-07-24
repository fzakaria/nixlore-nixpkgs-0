From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-mare-player: init at 0.3.0
Date: Fri, 24 Jul 2026 02:23:33 +0000
Message-ID: <543142.c5065530775@nixpkgs.nixlore.dev>
In-Reply-To: <543142@nixpkgs.nixlore.dev>
References: <543142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543142#issuecomment-5065530775
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [346](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30053082780/job/89359133070#step:6:4348)
>   cosmic-ext-applet-mare-player> test localizer_fn::localizer_can_be_called_multiple_times ... ok
>   cosmic-ext-applet-mare-player> test localizer_fn::localizer_available_languages_includes_english ... ok
>   cosmic-ext-applet-mare-player> test localizer_fn::localizer_returns_valid_boxed_localizer ... ok
>   cosmic-ext-applet-mare-player> 
>   cosmic-ext-applet-mare-player> failures:
>   cosmic-ext-applet-mare-player> 
>   cosmic-ext-applet-mare-player> ---- language_loader::language_loader_current_language_is_english_fallback stdout ----
>   cosmic-ext-applet-mare-player> 
>   cosmic-ext-applet-mare-player> thread 'language_loader::language_loader_current_language_is_english_fallback' (38213) panicked at tests/i18n.rs:51:9:
>   cosmic-ext-applet-mare-player> assertion `left == right` failed: fallback language should be English, got LanguageIdentifier { language: Language(Some("fr")), script: None, region: None, variants: None }
>   cosmic-ext-applet-mare-player>   left: "fr"
>   cosmic-ext-applet-mare-player>  right: "en"
>   cosmic-ext-applet-mare-player> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
>   cosmic-ext-applet-mare-player> 
>   cosmic-ext-applet-mare-player> 
>   cosmic-ext-applet-mare-player> failures:
>   cosmic-ext-applet-mare-player>     language_loader::language_loader_current_language_is_english_fallback
>   cosmic-ext-applet-mare-player> 
>   cosmic-ext-applet-mare-player> test result: FAILED. 19 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
>   cosmic-ext-applet-mare-player> 
>   cosmic-ext-applet-mare-player> error: test failed, to rerun pass `-p cosmic-applet-mare --test i18n`
> ```

I assume this is with arm? I only have a x86 machine so not sure how to test this :p
