From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Tue, 23 Jun 2026 16:49:38 +0000
Message-ID: <523179.c4781476174@nixpkgs.nixlore.dev>
In-Reply-To: <523179@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#issuecomment-4781476174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note on the 2.9.3 update: We can only update to python 3.14 after the current staging is merged as aws-sam-translator and pydantic are already fixed there.

```
error: aws-sam-translator-1.106.0 not supported for interpreter python3.14
```
