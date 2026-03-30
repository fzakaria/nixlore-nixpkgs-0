From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.31.9 -> 1.31.10
Date: Mon, 30 Mar 2026 19:35:38 +0000
Message-ID: <501541.c4157647445@nixpkgs.nixlore.dev>
In-Reply-To: <501541@nixpkgs.nixlore.dev>
References: <501541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501541#issuecomment-4157647445
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 days ago, the author has decided to rewrite the entire repository history due to a DMCA notice: https://github.com/mikf/gallery-dl/discussions/9304#discussioncomment-16347677

As it currently stands, this version will no longer work and we'd need to wait for them to cut a new release. Testing locally, not only the hash has changed but the application will crash with:

```bash
ModuleNotFoundError: No module named 'gallery_dl.extractor.exhentai'
```
