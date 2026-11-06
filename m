From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Fri, 06 Nov 2026 14:40:25 +0000
Message-ID: <582477.r5801453515@nixpkgs.nixlore.dev>
In-Reply-To: <582477@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#pullrequestreview-5801453515
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the PR! The package currently fails to build on macOS due to tests failing in the sandbox, so it might be helpful to mark these tests as skippable. I was able to build and verify by manually disabling testing.
