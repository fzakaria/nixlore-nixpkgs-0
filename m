From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imgui: 1.91.4 -> 1.93.0, imtui: patch, dartsim: 6.15.0 -> 6.20.3
Date: Thu, 26 Nov 2026 23:23:59 +0000
Message-ID: <582140.c7205508261@nixpkgs.nixlore.dev>
In-Reply-To: <582140@nixpkgs.nixlore.dev>
References: <582140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582140#issuecomment-7205508261
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582140`
Commit: `6a525d07388054b5405b74669615ae15ddc4c79b`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- dartsim
- python313Packages.dartsim
- python314Packages.dartsim

  ✅ 9 packages built:

- fcl
- libccd
- imtui
- implot
- imgui-file-dialog
- imnodes
- imgui
- sony-headphones-client
- comaps

---

Error logs: `x86_64-linux`

dartsim
<pre>Warning [GenericJoint.hpp:2291] [GenericJoint::addChildBiasForceToDynamic] Non-finite bias force detected for joint [joint 4]. Skipping bias force contribution.
Warning [GenericJoint.hpp:2291] [GenericJoint::addChildBiasForceToDynamic] Non-finite bias force detected for joint [joint 3]. Skipping bias force contribution.
Warning [GenericJoint.hpp:2291] [GenericJoint::addChildBiasForceToDynamic] Non-finite bias force detected for joint [joint 2]. Skipping bias force contribution.
Warning [GenericJoint.hpp:2544] [GenericJoint::updateAccelerationDynamic] Non-finite joint accelerations detected for joint [joint 1]. Setting accelerations to zero to avoid instability.
Warning [BodyNode.cpp:2109] [BodyNode::updateTransmittedForceFD] Non-finite transmitted force detected for body [link 1]. Setting force to zero to avoid simulation instability.
Warning [GenericJoint.hpp:2544] [GenericJoint::updateAccelerationDynamic] Non-finite joint accelerations detected for joint [joint 2]. Setting accelerations to zero to avoid instability.
Warning [BodyNode.cpp:2109] [BodyNode::updateTransmittedForceFD] Non-finite transmitted force detected for body [link 2]. Setting force to zero to avoid simulation instability.

99% tests passed, 1 tests failed out of 170

Label Time Summary:
long-measurement     = 174.68 sec*proc (2 tests)
no-coverage-value    = 202.91 sec*proc (3 tests)

Total Test time (real) = 1545.02 sec

The following tests FAILED:
	 58 - test_World (Timeout)
Errors while running CTest</pre>

python313Packages.dartsim
<pre>Warning [BodyNode.cpp:2109] [BodyNode::updateTransmittedForceFD] Non-finite transmitted force detected for body [link 17]. Setting force to zero to avoid simulation instability.
Warning [GenericJoint.hpp:2544] [GenericJoint::updateAccelerationDynamic] Non-finite joint accelerations detected for joint [joint 18]. Setting accelerations to zero to avoid instability.
Warning [BodyNode.cpp:2109] [BodyNode::updateTransmittedForceFD] Non-finite transmitted force detected for body [link 18]. Setting force to zero to avoid simulation instability.
Warning [GenericJoint.hpp:2544] [GenericJoint::updateAccelerationDynamic] Non-finite joint accelerations detected for joint [joint 19]. Setting accelerations to zero to avoid instability.
Warning [BodyNode.cpp:2109] [BodyNode::updateTransmittedForceFD] Non-finite transmitted force detected for body [link 19]. Setting force to zero to avoid simulation instability.
Warning [GenericJoint.hpp:2544] [GenericJoint::updateAccelerationDynamic] Non-finite joint accelerations detected for joint [joint 20]. Setting accelerations to zero to avoid instability.
Warning [BodyNode.cpp:2109] [BodyNode::updateTransmittedForceFD] Non-finite transmitted force detected for body [link 20]. Setting force to zero to avoid simulation instability.

99% tests passed, 1 tests failed out of 170

Label Time Summary:
long-measurement     =  57.77 sec*proc (2 tests)
no-coverage-value    =  70.27 sec*proc (3 tests)

Total Test time (real) = 1523.97 sec

The following tests FAILED:
	 58 - test_World (Timeout)
Errors while running CTest</pre>

python314Packages.dartsim
<pre>Warning [GenericJoint.hpp:2291] [GenericJoint::addChildBiasForceToDynamic] Non-finite bias force detected for joint [joint 5]. Skipping bias force contribution.
Warning [GenericJoint.hpp:2291] [GenericJoint::addChildBiasForceToDynamic] Non-finite bias force detected for joint [joint 4]. Skipping bias force contribution.
Warning [GenericJoint.hpp:2291] [GenericJoint::addChildBiasForceToDynamic] Non-finite bias force detected for joint [joint 3]. Skipping bias force contribution.
Warning [GenericJoint.hpp:2291] [GenericJoint::addChildBiasForceToDynamic] Non-finite bias force detected for joint [joint 2]. Skipping bias force contribution.
Warning [GenericJoint.hpp:2544] [GenericJoint::updateAccelerationDynamic] Non-finite joint accelerations detected for joint [joint 1]. Setting accelerations to zero to avoid instability.
Warning [BodyNode.cpp:2109] [BodyNode::updateTransmittedForceFD] Non-finite transmitted force detected for body [link 1]. Setting force to zero to avoid simulation instability.
Warning [GenericJoint.hpp:2544] [GenericJoint::updateAccelerationDynamic] Non-finite joint accelerations detected for joint [joint 2]. Setting accelerations to zero to avoid instability.

99% tests passed, 1 tests failed out of 170

Label Time Summary:
long-measurement     = 470.71 sec*proc (2 tests)
no-coverage-value    = 539.90 sec*proc (3 tests)

Total Test time (real) = 1549.96 sec

The following tests FAILED:
	 58 - test_World (Timeout)
Errors while running CTest</pre>
