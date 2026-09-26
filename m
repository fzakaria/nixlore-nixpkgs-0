From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: typstPackages: unreachable homepages
Date: Sat, 26 Sep 2026 19:37:31 +0000
Message-ID: <567227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567227
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages have broken links:

* typstPackages.modern-hust-cse-report_0_1_2 - outdated homepage, should be https://github.com/DzmingLi/hust-cse-report
* typstPackages.modern-hkust-thesis_{0_1_1,0_1_0} - missing homepage
* typstPackages.fh-joanneum-iit-thesis_{2_4_0,2_3_0,2_2_0,2_1_2,2_0_5,2_0_2,1_2_3,1_2_2,1_2_0} - missing homepage

However, as pointed out [here](https://github.com/NixOS/nixpkgs/pull/566973#discussion_r4112484185), it isn't possible to update or remove them, as they'd get overwritten by the scraper in the next Typst Universe bump. This also can't be fixed upstream, since it is write-once.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567227
