From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-common: 4.1.1 -> 4.1.2
Date: Sat, 07 Nov 2026 06:42:41 +0000
Message-ID: <582981.c6703499877@nixpkgs.nixlore.dev>
In-Reply-To: <582981@nixpkgs.nixlore.dev>
References: <582981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6703499877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging into it. The `devpi-server` failure on x86_64-linux is a separate flaky test: `test_devpi_server/test_model.py::TestStage::test_doczip_uploaded_hook` failed with `_queue.Empty` after 1136 passed, so it does not look related to `devpi-common`. The `devpi-web` failures are the test you linked, so this stays red until `devpi-web` gets the upstream fix. Your #584100 should cover both.
