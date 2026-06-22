From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendataloader-pdf: Update mvnHash
Date: Mon, 22 Jun 2026 15:29:33 +0000
Message-ID: <523611.c4769997682@nixpkgs.nixlore.dev>
In-Reply-To: <523611@nixpkgs.nixlore.dev>
References: <523611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523611#issuecomment-4769997682
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by a version range for verapdf in opendataloader-pdf's build. It was fixed in #534204 by updating to the latest opendataloader-pdfs release tag which also happens to fix the version range to a single version.
