From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: use pyproject = true, clean up
Date: Fri, 18 Jul 2025 22:26:13 +0000
Message-ID: <426478.c3090956570@nixpkgs.nixlore.dev>
In-Reply-To: <426478@nixpkgs.nixlore.dev>
References: <426478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426478#issuecomment-3090956570
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pyarrow` doesn't seem to be used anywhere in the codebase, but it *is* declared as a dependency by upstream.

The behaviour with `pyproject = true` is that there is an extra check which checks if every dependency in https://github.com/MultiQC/MultiQC/blob/f55af3b8ece8073aac4e188b861732f52996e24b/pyproject.toml#L9-L34 is available.

Apparently it is there for parquet support. I don't really know much about this topic.
