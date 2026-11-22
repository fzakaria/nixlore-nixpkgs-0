From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_jing-trang_20181222_=E2=86=92_20241231?=
Date: Sun, 22 Nov 2026 22:22:04 +0000
Message-ID: <444188.c7086761783@nixpkgs.nixlore.dev>
In-Reply-To: <444188@nixpkgs.nixlore.dev>
References: <444188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444188#issuecomment-7086761783
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at it in 0e34a3ccff3f55d0a13889e7779f25bd84e3122b. We need to generate `modprobe.xml`, and then add `lib/testng-ant.jar` to the classpath, but the tests still fail...
