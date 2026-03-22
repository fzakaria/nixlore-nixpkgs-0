From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.5
Date: Sun, 22 Mar 2026 11:57:40 +0000
Message-ID: <500165.c4106128499@nixpkgs.nixlore.dev>
In-Reply-To: <500165@nixpkgs.nixlore.dev>
References: <500165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500165#issuecomment-4106128499
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Both 6.3 (Jun 2026) and 7.0 (Nov 2026) are supported by the vendor.

My bad, I had incorrectly assumed that 6.3 would reach end-of-life earlier. I concur with the overall assessment.

One minor remark regarding naming conventions. I recommend retaining the underscore-separated version scheme. Comparable packages (e.g. jre, openjdk, gcc) typically follow the `<package><major-version>` pattern. However, in those cases only the major version is encoded in the package identifier.
For Graylog, each X.Y release is treated as a major version. Hence, two version components must be represented explicitly. The form `graylog_X_Y` therefore conveys the intended semantics more precisely than `graylogXY` IMO, which could be interpreted as version `XY.x.x`.
