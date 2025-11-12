From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.kagglehub: init at 0.3.13
Date: Wed, 12 Nov 2025 14:48:01 +0000
Message-ID: <460928.c3522322626@nixpkgs.nixlore.dev>
In-Reply-To: <460928@nixpkgs.nixlore.dev>
References: <460928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460928#issuecomment-3522322626
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

=\ I'm guessing there's no tests we can run until the revdeps are packaged. All samples in the README appear to require an auth token, including the "integration tests". Bottom line is: I can't reason if any of this is functional.

For context: during a call Gaetan mentioned the actual goal is to package `executorch` and `torchtune`, which happen to depend on this... bloatware

EDIT: Ah, kagglehub does have unit tests with some sort of mocks after all, and looking at the commit history I think they were at least read, possibly written, by humans https://github.com/Kaggle/kagglehub/blame/main/tests/test_package_multithreading.py... merge, yolo, I guess
