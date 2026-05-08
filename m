From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Fri, 08 May 2026 17:54:00 +0000
Message-ID: <517588.r4254285323@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#pullrequestreview-4254285323
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Generally LGTM; the only thing that might need changing is that `plover` _might_ need to be moved to `buildInputs` (adding my own plugin I'm developing to plover's `dependencies` using `overridePythonArgs` caused a failure somewhere because plover was defined twice). If that turns out to be the case, that can be addressed in a follow-up PR (or a better plugin adding mechanism that's not fragile in this manner should be added, which is probably the correct approach anyway).

Reviewed-by: Pandapip1 <Pandapip1@users.noreply.github.com>
