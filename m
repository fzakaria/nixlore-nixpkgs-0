From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipafont: use installFonts
Date: Fri, 15 May 2026 23:42:48 +0000
Message-ID: <516624.r4302020756@nixpkgs.nixlore.dev>
In-Reply-To: <516624@nixpkgs.nixlore.dev>
References: <516624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516624#pullrequestreview-4302020756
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
│ │ │ @@ -1 +1 @@
│ │ │ -opentype
│ │ │ +truetype
```
Not sure why this was install in opentype?

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
