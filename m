From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Wed, 20 Aug 2025 09:18:40 +0000
Message-ID: <434721.c3205070017@nixpkgs.nixlore.dev>
In-Reply-To: <434721@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#issuecomment-3205070017
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing my notes and change log here. Don't mind. I'll ping you for help/review.

- added a new method for fetching v7+
- updated oo_install to clean the files as upstream

Issues/TODOs:
- the --check flag also checks for the newer versions and it finds mismatch in commit hashes
- patch the install_version() method to check and not download
