From: "abcsds" <abcsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kanbn: init at 0.6.0
Date: Mon, 20 Jul 2026 13:55:36 +0000
Message-ID: <543850.c5023047664@nixpkgs.nixlore.dev>
In-Reply-To: <543850@nixpkgs.nixlore.dev>
References: <543850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543850#issuecomment-5023047664
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- As suggested by @mkg20001: Updated to run on `nodejs_24` (the current default); build and the NixOS VM test both pass on it.
- Added a module assertion that fails evaluation early when no `POSTGRES_URL` source is configured (`createLocally`, `database.url`, `environmentFile`, or `extraEnvironment`), per the Copilot review comment.
