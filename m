From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sun, 12 Apr 2026 04:45:38 +0000
Message-ID: <500850.c4230773393@nixpkgs.nixlore.dev>
In-Reply-To: <500850@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#issuecomment-4230773393
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, previous issues are solved now:
- clang module cache is moved to a temporary location (until https://github.com/NixOS/nixpkgs/pull/508307 is merged to fix it globally)
- frameworks are linked in correctly
- the -mac build is still enabled with new ibtool/actool combo
