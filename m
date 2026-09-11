From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ludusavi: don't install bundled fonts, fix darwin build
Date: Fri, 11 Sep 2026 23:36:36 +0000
Message-ID: <561055.r5184252105@nixpkgs.nixlore.dev>
In-Reply-To: <561055@nixpkgs.nixlore.dev>
References: <561055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561055#pullrequestreview-5184252105
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1 +1 @@
│ │ │ -TTF
│ │ │ +truetype
│ │ │   --- result-local/share/fonts/TTF
│ │ ├── +++ result-remote/share/fonts/truetype
│ │ │ ├── file list
│ │ │ │ @@ -1 +1,2 @@
│ │ │ │ +MaterialIcons-Regular.ttf
│ │ │ │ +NotoSans-Regular.ttf
│ │ │ │ -MaterialIcons-Regular.ttf
```
`ludusavi` now includes `NotoSans-Regular`, is this wanted?
