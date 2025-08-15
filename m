From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm_1_7: 1.7.1 -> 1.7.3
Date: Fri, 15 Aug 2025 20:59:22 +0000
Message-ID: <434044.c3192742337@nixpkgs.nixlore.dev>
In-Reply-To: <434044@nixpkgs.nixlore.dev>
References: <434044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434044#issuecomment-3192742337
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't push to your branch so I'll leave this here:
```diff
diff --git a/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch b/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch
index 1892cdf63a19..d022d87d00aa 100644
--- a/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch
+++ b/pkgs/by-name/ka/kanidm/provision-patches/1_7/recover-account.patch
@@ -45,9 +45,9 @@ index 90ccb1927..85e31ddef 100644
  pub enum AdminTaskRequest {
 -    RecoverAccount { name: String },
 +    RecoverAccount { name: String, password: Option<String> },
+     DisableAccount { name: String },
      ShowReplicationCertificate,
      RenewReplicationCertificate,
-     RefreshReplicationConsumer,
 @@ -309,8 +309,8 @@ async fn handle_client(
  
          let resp = async {
```
