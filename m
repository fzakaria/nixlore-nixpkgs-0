From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: 12.1.0.17900 -> 12.1.2.22571
Date: Sat, 13 Sep 2025 09:36:49 +0000
Message-ID: <441614.c3287925951@nixpkgs.nixlore.dev>
In-Reply-To: <441614@nixpkgs.nixlore.dev>
References: <441614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441614#issuecomment-3287925951
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contributions!

Looks like built-in [CEF](https://github.com/chromiumembedded) is not working (on my computer, at least), so things depend on CEF will simply not work. For example, the template:

https://github.com/user-attachments/assets/91d80063-2b26-4863-95fa-8560aef2d6da

It will forever stuck on loading screen on my side.

I thoroughly went through your PR, seems like you removed some dependencies in `buildInputs`. As far as I know, some of them are explicitly added for CEF to be functional. Maybe we can add some dependencies back and see if CEF will work again.
