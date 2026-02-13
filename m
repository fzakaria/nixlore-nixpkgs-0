From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Fri, 13 Feb 2026 17:18:24 +0000
Message-ID: <483141.c3898353045@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3898353045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I tracked down the reproducibility issue - the `local_jdk` directory was embedding machine-specific sandbox paths in `BUILD.bazel`. Added it to the removal list in the latest commit. Mind giving it another test?

Indeed, it now works. Well done on the troubleshooting!
