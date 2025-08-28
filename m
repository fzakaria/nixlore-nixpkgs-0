From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd-calibration
Date: Thu, 28 Aug 2025 21:39:58 +0000
Message-ID: <430685.c3235018128@nixpkgs.nixlore.dev>
In-Reply-To: <430685@nixpkgs.nixlore.dev>
References: <430685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430685#issuecomment-3235018128
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks, got on the forked one because I clicked on the reference of the PR 🙈 . I think the entire `tryDownload` function could be just

```bash
"${curl[@]}" --fail "$url" --output "$downloadedFile"
success=1
```

Puh the whole builder is a bit odd shell scripting style altogether.
