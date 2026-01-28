From: "Continous" <Continous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protontricks: can't install visual C++ runtime libraries
Date: Wed, 28 Jan 2026 08:34:46 +0000
Message-ID: <479497.c3809793931@nixpkgs.nixlore.dev>
In-Reply-To: <479497@nixpkgs.nixlore.dev>
References: <479497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479497#issuecomment-3809793931
X-GitHub-Login: Continous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is also a problem even if running in silent (-q) mode. It still hangs. Identical log ending.

Edit: As pointed out on the protontricks issue thread, for some reason installing d3dcompiler_47 beforehand does resolve the issue. Though, this is a sample size of seemingly 3.
