From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: 1.36.35 -> 1.36.36, fix building against FFmpeg 8.0
Date: Sat, 15 Nov 2025 15:56:00 +0000
Message-ID: <448601.c3536618082@nixpkgs.nixlore.dev>
In-Reply-To: <448601@nixpkgs.nixlore.dev>
References: <448601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448601#issuecomment-3536618082
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448601  -a nixosTests.zoneminder`
Commit: [`caeda8c5103829237705ad6785ba1f7ee3f12c6a`](https://github.com/NixOS/nixpkgs/commit/caeda8c5103829237705ad6785ba1f7ee3f12c6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caeda8c5103829237705ad6785ba1f7ee3f12c6a..pull/448601/head))
Merge: [`6313535da0e0d33dea692faf29ddfe4f2c4caf10`](https://github.com/NixOS/nixpkgs/commit/6313535da0e0d33dea692faf29ddfe4f2c4caf10)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19392095681

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nixosTests.zoneminder
- zoneminder

---

Error logs: `x86_64-linux`

zoneminder
<pre>Installing /build/source/build/onvif/proxy/output/WSNotification::Types::ResumeFailedFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::SimpleTopicExpression.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::SubscribeCreationFailedFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::SubscriptionPolicyType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicExpressionDialectUnknownFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicExpressionType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicNamespaceType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicNotSupportedFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicSetType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToCreatePullPointFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToDestroyPullPointFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToDestroySubscriptionFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToGetMessagesFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnacceptableInitialTerminationTimeFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnacceptableTerminationTimeFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnrecognizedPolicyRequestFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnsupportedPolicyRequestFaultType.3
[ 72%] Built target zmonvifproxy
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nixosTests.zoneminder
- zoneminder

---

Error logs: `aarch64-linux`

zoneminder
<pre>Installing /build/source/build/onvif/proxy/output/WSNotification::Types::SimpleTopicExpression.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::SubscribeCreationFailedFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::SubscriptionPolicyType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicExpressionDialectUnknownFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicExpressionType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicNamespaceType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicNotSupportedFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicSetType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::TopicType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToCreatePullPointFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToDestroyPullPointFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToDestroySubscriptionFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnableToGetMessagesFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnacceptableInitialTerminationTimeFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnacceptableTerminationTimeFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnrecognizedPolicyRequestFaultType.3
Installing /build/source/build/onvif/proxy/output/WSNotification::Types::UnsupportedPolicyRequestFaultType.3
[ 72%] Built target zmonvifproxy
make[1]: *** [CMakeFiles/Makefile2:605: src/CMakeFiles/zm.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
