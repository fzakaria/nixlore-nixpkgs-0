From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: use system zstd
Date: Fri, 30 Oct 2026 01:45:28 +0000
Message-ID: <580745.r5707160807@nixpkgs.nixlore.dev>
In-Reply-To: <580745@nixpkgs.nixlore.dev>
References: <580745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580745#pullrequestreview-5707160807
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok rebuilt, and this time it worked. Built, tests pass, built binary runs and serves files as expected. ldd shows the new dependency.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
