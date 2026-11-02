From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: clarify to check AI policy's compliance checkmarks
Date: Mon, 02 Nov 2026 05:08:43 +0000
Message-ID: <582093.patch.e69c2fe49981@nixpkgs.nixlore.dev>
In-Reply-To: <582093@nixpkgs.nixlore.dev>
References: <582093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582093/commits/e69c2fe499814f1e58cb40a34a45ad04fcd7ccc3
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/578223
---
 CONTRIBUTING.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index bee2e5675ea8..8dcbc59ee1b7 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -917,6 +917,9 @@ This can be achieved by establishing confidence in the correctness of the toolin
 As the inner workings of LLM‐based AI tools cannot be sufficiently understood at present, only the latter two options are available when those are used; vibe coding without review is not permitted.
 When automation is used to verify output, the verification tooling itself must be disclosed and reviewed in line with this policy.
 
+Checkboxes, such as those in pull requests or new issue templates that ask whether this policy has been followed, must be checked.
+Non-use of LLM-based AI tools is in compliance with this policy.
+
 This policy applies equally to any further discussion of a contribution.
 Comments and reviews must separately satisfy the same requirements of understanding, review, and disclosure.
 Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately, without simply forwarding messages back and forth to automated tools.
