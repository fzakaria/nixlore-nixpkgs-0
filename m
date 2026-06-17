From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDartApplication: Check if variable is defined
Date: Wed, 17 Jun 2026 19:24:04 +0000
Message-ID: <521216.r4518922198@nixpkgs.nixlore.dev>
In-Reply-To: <521216@nixpkgs.nixlore.dev>
References: <521216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521216#pullrequestreview-4518922198
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not the right fix, `passAsFile` should be making `pubspecLockFilePath` exist from `pubspecLockFile`.
