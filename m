From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.36.0 -> 1.37.0
Date: Fri, 24 Jul 2026 22:07:48 +0000
Message-ID: <545340.c5074898144@nixpkgs.nixlore.dev>
In-Reply-To: <545340@nixpkgs.nixlore.dev>
References: <545340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545340#issuecomment-5074898144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look like the selenium tests need an update.

They hang at the `New Item` click.
```
ElementClickInterceptedException Message: Element <button class="aria-expanded:tw-bg-bg-brand-strong aria-expanded:tw-border-border-brand-strong aria-expanded:tw-text-fg-contrast focus-visible:!tw-border-transparent focus-visible:tw-bg-bg-brand-strong focus-visible:tw-border-border-brand-strong focus-visible:tw-outline-none focus-visible:tw-ring-2 focus-visible:tw-ring-border-focus focus-visible:tw-ring-offset-1 focus-visible:tw-z-10 hover:tw-bg-bg-brand-strong hover:tw-border-border-brand-strong hover:tw-no-underline hover:tw-text-fg-contrast tw-bg-bg-brand tw-border tw-border-border-brand tw-border-solid tw-font-medium tw-no-underline tw-outline-none tw-text-center tw-text-fg-contrast tw-transition tw-inline-block tw-pb-[calc(0.625rem_-_1px)] tw-pt-[calc(0.625rem_-_1px)] tw-px-4 tw-rounded-xl tw-text-sm/5 ng-star-inserted" type="button"> is not clickable at point (948,662) because another element <div class="cdk-overlay-backdrop tw-fixed tw-bg-bg-overlay tw-inset-0 cdk-overlay-backdrop-showing"> obscures it; For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#elementclickinterceptedexception
```
