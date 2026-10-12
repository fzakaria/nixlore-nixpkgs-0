From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Mon, 12 Oct 2026 20:55:48 +0000
Message-ID: <563730.r5495861163@nixpkgs.nixlore.dev>
In-Reply-To: <563730@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#pullrequestreview-5495861163
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some unused imports in channel and the mainProgram is wrong.

Your commits seem to have gotten messed up; please fix.

Could you remove the platform constraints? The platforms are already constrained via the dependencies and AFAIK the packages do not impose additional constraints.
