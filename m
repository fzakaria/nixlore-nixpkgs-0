From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.73.0 -> 7.75.1
Date: Fri, 17 Oct 2025 10:44:45 +0000
Message-ID: <452197.rc2439288369@nixpkgs.nixlore.dev>
In-Reply-To: <452197.rc2436603826@nixpkgs.nixlore.dev>
References: <452197@nixpkgs.nixlore.dev> <452197.rc2436603826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452197#discussion_r2439288369
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
> @@ -123,24 +123,24 @@ index 78c7563..83d196c 100644
> [...]
> ++    const emojiToNotoName = (emoji: string): string =>
> ++      `emoji_u${
> ++        [...emoji]
> ++          .filter(c => c != "\ufe0f")
> ++          .map(c => c.codePointAt(0)?.toString(16).padStart(4, "0"))
> ++          .join("_")
> ++      }.png`;
> ++    return `file://@noto-emoji-pngs@/${emojiToNotoName(emoji.value)}`;

Thanks, applied your patch.
