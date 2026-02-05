From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.221.5 -> 0.222.2
Date: Thu, 05 Feb 2026 15:14:02 +0000
Message-ID: <487011.c3854313421@nixpkgs.nixlore.dev>
In-Reply-To: <487011@nixpkgs.nixlore.dev>
References: <487011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487011#issuecomment-3854313421
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding this patch and it still does not work, I think it may not be working due to the `Cargo.lock` needing an update:

```patch
--- a/crates/title_bar/Cargo.toml
+++ b/crates/title_bar/Cargo.toml
@@ -69,6 +69,7 @@ http_client = { workspace = true, features = ["test-support"] }
 notifications = { workspace = true, features = ["test-support"] }
 pretty_assertions.workspace = true
 project = { workspace = true, features = ["test-support"] }
+remote = { workspace = true, features = ["test-support"] }
 rpc = { workspace = true, features = ["test-support"] }
 settings = { workspace = true, features = ["test-support"] }
 tree-sitter-md.workspace = true
 ```
 
 Do you think I need the exact patch that you gave me?
