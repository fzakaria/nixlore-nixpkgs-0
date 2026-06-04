From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xit: init at 0-unstable-2026-10-03
Date: Thu, 04 Jun 2026 22:07:43 +0000
Message-ID: <517746.c4626458631@nixpkgs.nixlore.dev>
In-Reply-To: <517746@nixpkgs.nixlore.dev>
References: <517746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517746#issuecomment-4626458631
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SkohTV Confident this will work. The issue was that the check phase didn't use the same dep store as the build. Needed to be linked together.
