From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installFonts: add `{include,exclude}Fonts`
Date: Sun, 26 Apr 2026 00:53:54 +0000
Message-ID: <513516.c4320938516@nixpkgs.nixlore.dev>
In-Reply-To: <513516@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516#issuecomment-4320938516
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
for f in "${excludeFonts[@]}"; do
    find -name "$f" -delete
done
```

could also do an exclude, I'm not sure which is preferred, maybe both? (I know we discussed this over discord, but just for completeness in the issue)
