From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Tue, 23 Jun 2026 18:19:56 +0000
Message-ID: <511880.c4782187700@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4782187700
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. But if that's the case, I think the best pattern is probably going to be having them under `services.stalwart.<minor version>`. Unless I'm misunderstanding your intent, having only one one `services.stalwart` and one `services.stalwart_latest` will allow the creation of broken systems where the configuration and the state don't match when a `stalwart` version bump occurs.
