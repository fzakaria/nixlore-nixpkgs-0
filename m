From: "markasoftware-tc" <markasoftware-tc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.angr
Date: Thu, 19 Mar 2026 18:56:32 +0000
Message-ID: <501379.c4092568409@nixpkgs.nixlore.dev>
In-Reply-To: <501379@nixpkgs.nixlore.dev>
References: <501379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501379#issuecomment-4092568409
X-GitHub-Login: markasoftware-tc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Angr does actually have a Cargo.lock, it's just at the repo root. Should be easy then for someone more familiar with python/rust packaging than I.
