From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-sdk-for-cpp.core-amqp: fix build with GCC 16
Date: Sun, 08 Nov 2026 15:00:44 +0000
Message-ID: <583632.c6723055643@nixpkgs.nixlore.dev>
In-Reply-To: <583632@nixpkgs.nixlore.dev>
References: <583632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583632#issuecomment-6723055643
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · e08970817d7468500e23f9ffe58435f4dc4034df → 1efdc0a9c546caa332795df265a2615953e478d2
```sh
npb -s aarch64-linux -s aarch64-darwin --base e08970817d7468500e23f9ffe58435f4dc4034df --head d9324a5a553c6fdc126c07a9344209972145d665 --patch d9324a5a553c6fdc126c07a9344209972145d665...1efdc0a9c546caa332795df265a2615953e478d2
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

🚫 → ✅ · 2 packages
- `azure-sdk-for-cpp.messaging-eventhubs-checkpointstore-blob`
- `azure-sdk-for-cpp.messaging-eventhubs`

❌ → ✅ · 1 package
- `azure-sdk-for-cpp.core-amqp`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `azure-sdk-for-cpp.core-amqp`
- `azure-sdk-for-cpp.messaging-eventhubs-checkpointstore-blob`
- `azure-sdk-for-cpp.messaging-eventhubs`
