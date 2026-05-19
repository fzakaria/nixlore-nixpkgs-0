From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typesense: update patches
Date: Tue, 19 May 2026 08:49:07 +0000
Message-ID: <521872.patch.ffbf771686ef@nixpkgs.nixlore.dev>
In-Reply-To: <521872@nixpkgs.nixlore.dev>
References: <521872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521872/commits/ffbf771686eff223399592ce0207fd3d3a7e1b81
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typesense/linux-only-metrics.patch      | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/typesense/linux-only-metrics.patch b/pkgs/development/python-modules/typesense/linux-only-metrics.patch
index ac667a3e42f1..47b4cfec0274 100644
--- a/pkgs/development/python-modules/typesense/linux-only-metrics.patch
+++ b/pkgs/development/python-modules/typesense/linux-only-metrics.patch
@@ -39,10 +39,3 @@ index 1e1ea47..fecf3c0 100644
      assert "typesense_memory_active_bytes" in response
      assert "typesense_memory_allocated_bytes" in response
      assert "typesense_memory_fragmentation_ratio" in response
-@@ -23,4 +27,4 @@ def test_actual_retrieve(actual_metrics: Metrics) -> None:
-     assert "typesense_memory_mapped_bytes" in response
-     assert "typesense_memory_metadata_bytes" in response
-     assert "typesense_memory_resident_bytes" in response
--    assert "typesense_memory_retained_bytes" in response
-\ No newline at end of file
-+    assert "typesense_memory_retained_bytes" in response
