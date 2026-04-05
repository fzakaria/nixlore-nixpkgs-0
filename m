From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] graylog(6_1, 6_0): mark vulnerable
Date: Sun, 05 Apr 2026 16:00:00 +0000
Message-ID: <501348.c4189107215@nixpkgs.nixlore.dev>
In-Reply-To: <501348@nixpkgs.nixlore.dev>
References: <501348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501348#issuecomment-4189107215
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can close this pr since https://github.com/NixOS/nixpkgs/pull/499866 drops 6.0 and 6.1 then when the pr merges we do a backport, Do you both agree?

Considering we need to follow the EOL policy, during 25.11 we will have 6.0 and 6.1 go EOL before 26.05.
Ref: https://go2docs.graylog.org/current/setting_up_graylog/supported_versions.htm
