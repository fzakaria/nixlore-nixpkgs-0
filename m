From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openeo: init at 0.43.0
Date: Sun, 10 Aug 2025 06:08:06 +0000
Message-ID: <432186.c3172398601@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186#issuecomment-3172398601
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, why should we disable the package on Python 3.13? Yes, it's not listed in `classifiers`, but it's not restricted in `python_requires` either: https://github.com/Open-EO/openeo-python-client/blob/v0.43.0/setup.py#L68


My reasoning was that since in the project README they only list until 3.12, I didn't even bother to try building it for 3.13.

![Screenshot_2025-08-10-00-05-52-760_com.github.android-edit.jpg](https://github.com/user-attachments/assets/8fbf371f-b648-4e03-a84e-8efc19a399bf)

Have a good night! I'll see the PR tomorrow.
