From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: launch failure
Date: Thu, 16 Oct 2025 09:04:46 +0000
Message-ID: <452453.c3409904707@nixpkgs.nixlore.dev>
In-Reply-To: <452453@nixpkgs.nixlore.dev>
References: <452453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452453#issuecomment-3409904707
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 	LANGUAGE = "en_GB",
>	LC_TIME = "en_DE.UTF-8",
>	LANG = "en_US.UTF-8"

You need to either remove these environment variables or ensure the locales are present using `i18n.extraLocales`.

Closing since this is not an issue in nixpkgs. Additionally, this issue was obviously created with an LLM. There is no information about the video acceleration issue raised in the "Key Warnings" section. I won't waste any further time on AI slop.
