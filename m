From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kip: init at 0.15.0
Date: Mon, 15 Jun 2026 19:27:13 +0000
Message-ID: <530983.r4500453871@nixpkgs.nixlore.dev>
In-Reply-To: <530983@nixpkgs.nixlore.dev>
References: <530983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530983#pullrequestreview-4500453871
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds but the resulting executable doesn't seem to do anything, not sure what exit code 250 means.

EDIT: Got `kip up` working (presumably) by setting `KIP_REALM`, `kip down` seems to require more than just some envvars but there's no documentation on what.
