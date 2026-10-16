From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Fri, 16 Oct 2026 16:12:41 +0000
Message-ID: <574874.c6219668759@nixpkgs.nixlore.dev>
In-Reply-To: <574874@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#issuecomment-6219668759
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't download CEF from the spotify website in this PR, just use the CEF we distribute. We don't need another one rotting with 1000 CVEs cause no one has updated it in two years.
