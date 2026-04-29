From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7zz: 26.00 -> 26.01
Date: Wed, 29 Apr 2026 09:25:00 +0000
Message-ID: <514393.r4195616027@nixpkgs.nixlore.dev>
In-Reply-To: <514393@nixpkgs.nixlore.dev>
References: <514393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514393#pullrequestreview-4195616027
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For jprofiler it might need `-snld` for dangerous symbolic links

https://github.com/NixOS/nixpkgs/pull/511832/changes#diff-8a9d89d2338b77df29192c552223b54c3d9898f5b8c4acc0559fb3dffa386c0fR51-R53

Since it's unfree and doesn't build in hydra and doesn't need `_7zz` for the linux build I can't remember if it was already broken but I'd imagine it was tbh.

---

LGTM

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
