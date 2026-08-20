From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/nspawn: allow unit settings added since systemd 250
Date: Thu, 20 Aug 2026 13:14:06 +0000
Message-ID: <554638.r4983083763@nixpkgs.nixlore.dev>
In-Reply-To: <554638@nixpkgs.nixlore.dev>
References: <554638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554638#pullrequestreview-4983083763
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. We should really get rid of these eval time checks since we're clearly not able to keep them up to date.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
