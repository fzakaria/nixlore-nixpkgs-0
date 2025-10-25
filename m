From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upower: 1.90.6 -> 1.90.10; remove old patches
Date: Sat, 25 Oct 2025 08:42:18 +0000
Message-ID: <438833.c3446261213@nixpkgs.nixlore.dev>
In-Reply-To: <438833@nixpkgs.nixlore.dev>
References: <438833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438833#issuecomment-3446261213
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping, **for Pantheon** I just checked [the logs](https://productionresultssa8.blob.core.windows.net/actions-results/0faf9b5b-dd68-40c6-9935-31daad21bb50/workflow-job-run-f32948e3-e307-5a24-b31e-877b53ca0bbf/logs/job/job-logs.txt?rsct=text%2Fplain&se=2025-10-25T08%3A48%3A01Z&sig=jQChAoBrkBFzfV7SIOKN%2BJV4mxmvkdgHgbar2kuX9P4%3D&ske=2025-10-25T17%3A42%3A22Z&skoid=ca7593d4-ee42-46cd-af88-8b886a2f84eb&sks=b&skt=2025-10-25T05%3A42%3A22Z&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skv=2025-11-05&sp=r&spr=https&sr=b&st=2025-10-25T08%3A37%3A56Z&sv=2025-11-05) provided in https://github.com/NixOS/nixpkgs/pull/438833#issuecomment-3369258520 and noticed that the failure is caused by touchegg, which is fixed in https://github.com/NixOS/nixpkgs/pull/449040 and unrelated to this PR.
```
2025-10-05T17:42:36.0286500Z touchegg> CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
2025-10-05T17:42:36.0287924Z touchegg>   Compatibility with CMake < 3.5 has been removed from CMake.
```
