From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aurulent-sans: migration to installFonts
Date: Mon, 18 May 2026 22:29:34 +0000
Message-ID: <521735.c4482796436@nixpkgs.nixlore.dev>
In-Reply-To: <521735@nixpkgs.nixlore.dev>
References: <521735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521735#issuecomment-4482796436
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: moves fonts into `opentype` directory:
```
│   --- result-local/share
├── +++ result-remote/share
│ │   --- result-local/share/fonts
│ ├── +++ result-remote/share/fonts
│ │ ├── file list
│ │ │ @@ -1,4 +1 @@
│ │ │ -AurulentSans-Bold.otf
│ │ │ -AurulentSans-BoldItalic.otf
│ │ │ -AurulentSans-Italic.otf
│ │ │ -AurulentSans-Regular.otf
│ │ │ +opentype
```
