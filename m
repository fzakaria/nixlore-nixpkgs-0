From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alegreya: use installFonts
Date: Fri, 15 May 2026 23:38:48 +0000
Message-ID: <517477.r4302007224@nixpkgs.nixlore.dev>
In-Reply-To: <517477@nixpkgs.nixlore.dev>
References: <517477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517477#pullrequestreview-4302007224
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1,4 +1,2 @@
│ │ │ -otf
│ │ │ -ttf
│ │ │ -woff
│ │ │ -woff2
│ │ │ +opentype
│ │ │ +truetype
```
woff/woff moved to `webfont`

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
