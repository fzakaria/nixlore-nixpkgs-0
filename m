From: "ChronosXYZ" <ChronosXYZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_element-call_0.11.1_=E2=86=92_0.16.3?=
Date: Mon, 16 Mar 2026 22:56:46 +0000
Message-ID: <491817.c4071168906@nixpkgs.nixlore.dev>
In-Reply-To: <491817@nixpkgs.nixlore.dev>
References: <491817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491817#issuecomment-4071168906
X-GitHub-Login: ChronosXYZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to update existing nixpkgs derivation to 0.18.0, hit the roadblock:
```
       > ➤ YN0018: │ matrix-js-sdk@https://github.com/matrix-org/matrix-js-sdk.git#commit=6e3efef0c5f660df47cf00874927dec1c75cc3cf: The remote archive doesn't match the expected checksum 
```

I updated `missing-hashes.json` and matrix-js-sdk commit hash to corresponding one. Got no luck. Would appreciate some help.
