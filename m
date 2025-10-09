From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catimg: use proper patch for cmake 4 compatibility
Date: Thu, 09 Oct 2025 09:41:44 +0000
Message-ID: <450222.c3385029760@nixpkgs.nixlore.dev>
In-Reply-To: <450222@nixpkgs.nixlore.dev>
References: <450222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450222#issuecomment-3385029760
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream PR has now merged (https://github.com/posva/catimg/pull/73), but there hasn't been a new release yet. The current nixpkgs version tracks the 2.7.0 release from 2020.

Should we keep this approach (carry the patch against 2.7.0) or update to a git snapshot that includes the fix?
