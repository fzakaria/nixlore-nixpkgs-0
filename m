From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefect: 3.4.5 -> 3.4.24; python3Packages.prefect: init at 3.4.24
Date: Tue, 14 Oct 2025 12:40:33 +0000
Message-ID: <449048.c3401614580@nixpkgs.nixlore.dev>
In-Reply-To: <449048@nixpkgs.nixlore.dev>
References: <449048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449048#issuecomment-3401614580
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff, thanks! I've added a missing dependency to prefect package and used `toPythonModule` instead of adding a duplicate module.
It seems that both are working now: https://github.com/user-attachments/assets/3be47a7c-56bd-4759-900c-528032e118ce
