From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Sun, 20 Sep 2026 17:35:36 +0000
Message-ID: <528908.c5751460871@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-5751460871
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the "private regulatory domain" i assume isn't something the user can configure?

> ```
>  *	If a wiphy is self-managed (%NL80211_ATTR_WIPHY_SELF_MANAGED_REG), then
>  *	its private regdomain is the only valid one for it. The regulatory
>  *	core is not used to help with compliance in this case.
> ```

i guess the private domain is probably mostly used for self-managed interfaces.

but that's not really relevant to what i was saying. i was just pointing out there is no per-card regdom in `hostapd.conf`.
