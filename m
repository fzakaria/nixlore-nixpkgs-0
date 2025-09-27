From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk-setup-hook: fix case where ln fails because file exists
Date: Sat, 27 Sep 2025 16:23:48 +0000
Message-ID: <446541.r3275012306@nixpkgs.nixlore.dev>
In-Reply-To: <446541@nixpkgs.nixlore.dev>
References: <446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446541#pullrequestreview-3275012306
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This happens when your fetched dependencies don't match the build-time ones, and that's usually because `fetch-deps` wasn't used.

We could make a better error message, but I don't think we should just skip them.
