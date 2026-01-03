From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: langchain-community
Date: Sat, 03 Jan 2026 03:34:06 +0000
Message-ID: <476486.c3706657127@nixpkgs.nixlore.dev>
In-Reply-To: <476486@nixpkgs.nixlore.dev>
References: <476486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476486#issuecomment-3706657127
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for filing this. This is actually a known issue between `sqlalchemy` and `duckdb`. https://github.com/Mause/duckdb_engine/issues/1379

FYI, the `Failed to batch ingest runs` messages don't affect the build, they happen after. (If I had a way to turn off that uploading I would.)
